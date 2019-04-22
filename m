From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ati_unfree + linux 4.9.x + GNOME3 = Unable to run X server
Date: Mon, 22 Apr 2019 13:03:22 +0000
Message-ID: <49726.c485412823@nixpkgs.nixlore.dev>
In-Reply-To: <49726@nixpkgs.nixlore.dev>
References: <49726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/49726#issuecomment-485412823
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I _expect_ the optimal choice depends on GPU generation, with newer ones shifting towards amdgpu(-pro), but I haven't investigated really.  I have a recent AMD GPU, and "amdgpu" seems quite fast there and without problems (but even general "modesetting" seemed the same, though I only used it shortly).
