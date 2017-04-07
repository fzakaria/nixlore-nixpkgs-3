From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-sta fails to build in combination with grsecurity/Pax
Date: Fri, 07 Apr 2017 22:41:34 +0000
Message-ID: <24718.c292668854@nixpkgs.nixlore.dev>
In-Reply-To: <24718@nixpkgs.nixlore.dev>
References: <24718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24718#issuecomment-292668854
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, out-of-tree modules are apt to break with grsec, and it's not much we can do about it on our end. I think you'll have more luck reporting this upstream.
