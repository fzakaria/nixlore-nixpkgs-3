From: "tongeren" <tongeren@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: broadcom-sta fails to build in combination with grsecurity/Pax
Date: Thu, 20 Apr 2017 11:12:30 +0000
Message-ID: <24718.c295688159@nixpkgs.nixlore.dev>
In-Reply-To: <24718@nixpkgs.nixlore.dev>
References: <24718@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24718#issuecomment-295688159
X-GitHub-Login: tongeren
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the explanation. 

I tried to get nixos to build via experimenting with disabling GrSecurity and PaX settings as you mentioned, but I unfortunately I could not obtain a succesful build. Is there a way to explicitely exclude out-of-tree modules like broadcom-sta from the hardening process?
