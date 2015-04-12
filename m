From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Symbolic links should be checked for validity
Date: Sun, 12 Apr 2015 07:15:32 +0000
Message-ID: <7327.c92002821@nixpkgs.nixlore.dev>
In-Reply-To: <7327@nixpkgs.nixlore.dev>
References: <7327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/7327#issuecomment-92002821
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, I think we can do that. We pass the output a few times already, and another pass probably won't slow us down too much.
