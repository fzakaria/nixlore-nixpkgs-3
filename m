From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Revert "mono5: fixup build by using older gnumake"
Date: Sat, 02 Jan 2027 13:36:57 +0000
Message-ID: <610545.c8308069967@nixpkgs.nixlore.dev>
In-Reply-To: <610545@nixpkgs.nixlore.dev>
References: <610545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/610545#issuecomment-8308069967
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Message-ID: <20270102133657.vax2hjL8wnRgcj7lZqeKTwq3UywXe26H_0FJQDr-jnQ@z>

I have no strong opinion about the target branch; `staging-next` for now as a compromise.  This _probably_ fixes darwin build ([regressed](https://hydra.nixos.org/build/358263550) on nixpkgs master already).
