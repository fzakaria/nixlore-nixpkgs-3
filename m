From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] teams: fixing pulseaudio access
Date: Fri, 17 Apr 2020 17:19:59 +0000
Message-ID: <85451.c615366854@nixpkgs.nixlore.dev>
In-Reply-To: <85451@nixpkgs.nixlore.dev>
References: <85451@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/85451#issuecomment-615366854
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not know why it works, but for me it fixed it. I'm not sure it's the cleanest solution. I used `strace` and saw that for some reason some pulseaudio libraries where not loaded (but since the log is a mess, I'm not even sure of this).
