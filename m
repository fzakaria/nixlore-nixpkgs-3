From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Intltool refers to a broken URL
Date: Sat, 29 Oct 2016 18:44:35 +0000
Message-ID: <19487.c257108627@nixpkgs.nixlore.dev>
In-Reply-To: <19487@nixpkgs.nixlore.dev>
References: <19487@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/19487#issuecomment-257108627
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jpierre03: right, I think I didn't notice my mistake due to our `fetchurl` trying the binary cache before the actual URLs. Now it should _really_ work.
