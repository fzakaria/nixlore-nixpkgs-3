From: "zimbatm" <zimbatm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Losing audio on the host when VirtualBox is installed
Date: Mon, 12 Sep 2016 09:15:36 +0000
Message-ID: <15005.c246292029@nixpkgs.nixlore.dev>
In-Reply-To: <15005@nixpkgs.nixlore.dev>
References: <15005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/15005#issuecomment-246292029
X-GitHub-Login: zimbatm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reported the issue upstream: https://www.virtualbox.org/ticket/15919

The next thing to do would be to upgrade VirtualBox as we're a couple of releases behind (and probably won't get support from upstream because of that).

@FRidh: I think the issue is on the kernel level. If the audio driver isn't loaded I don't think it will make a difference what audio library we're using.
