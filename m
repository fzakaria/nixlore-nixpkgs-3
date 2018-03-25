From: "xeji" <xeji@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ptlib: fix build
Date: Sun, 25 Mar 2018 16:33:25 +0000
Message-ID: <37772.c375983728@nixpkgs.nixlore.dev>
In-Reply-To: <37772@nixpkgs.nixlore.dev>
References: <37772@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/37772#issuecomment-375983728
X-GitHub-Login: xeji
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

 @7c6f434c `opal` build failure due to `error: call of overloaded 'abs(unsigned int)' is ambiguous` is a typical gcc7 symptom, looks unrelated to ptlib. Just checking if it builds with gcc6.
Edit: `opal` builds with gcc6, and then `sipcmd` succeeds as well.
