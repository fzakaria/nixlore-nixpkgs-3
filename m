From: "richardlarocque" <richardlarocque@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] xbmc: Add rtmp support
Date: Thu, 12 Feb 2015 06:19:08 +0000
Message-ID: <6090.c74023318@nixpkgs.nixlore.dev>
In-Reply-To: <6090@nixpkgs.nixlore.dev>
References: <6090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/6090#issuecomment-74023318
X-GitHub-Login: richardlarocque
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A brief update, for anyone who stumbles on this issue through Google or the commit history:

Kodi had some issues with the RTMP streams, which were reported upstream as http://trac.kodi.tv/ticket/15756.  It should be fixed, but my understanding is the fix won't be widely available until the next point release.

In the meantime, I've never seen an RTMP stream working on Kodi without patching it.  I figure it would be irresponsible to submit a change to Kodi that I've never tested successfully.  And I worry about unintended consequences from adding downstream patches I don't fully understand.  I think that the safest course of action for now is to do nothing.

I'll revisit this issue and make a new PR when 14.2 rolls out, assuming no one else has gotten around to it by that point.
