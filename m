From: "MaddieM4" <MaddieM4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix pianobar license to be accurate (MIT)
Date: Sat, 30 Aug 2014 01:35:10 +0000
Message-ID: <3776.c53945225@nixpkgs.nixlore.dev>
In-Reply-To: <3776@nixpkgs.nixlore.dev>
References: <3776@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/3776#issuecomment-53945225
X-GitHub-Login: MaddieM4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vcunat Good catch. Wikipedia includes the difference between the two licenses.

http://en.wikipedia.org/wiki/MIT_License#Various_versions

MIT includes an extra clause. Pianobar's license doesn't contain this clause, so it _is_ Expat. I'll make the necessary changes to this PR. The 'missing' clause should make no difference to us, as it regards using the identities of the copyright holders for advertising purposes.
