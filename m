From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: warn if new release is out
Date: Sun, 21 Jan 2024 09:05:42 +0000
Message-ID: <20182.c1902562091@nixpkgs.nixlore.dev>
In-Reply-To: <20182@nixpkgs.nixlore.dev>
References: <20182@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/20182#issuecomment-1902562091
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think we need any complicated mechanisms.  If you're using a version that's too far in the past, it's a red flag by itself.  Even if simple `nixos-rebuild --upgrade switch` would fix it.  I think the hardest part is how to show such warnings.
