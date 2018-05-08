From: "dezgeg" <dezgeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: can one control the encoding used by writeText ?
Date: Tue, 08 May 2018 11:26:11 +0000
Message-ID: <39847.c387371686@nixpkgs.nixlore.dev>
In-Reply-To: <39847@nixpkgs.nixlore.dev>
References: <39847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/39847#issuecomment-387371686
X-GitHub-Login: dezgeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes it matters because any ASCII text already is in "Unicode" (and also equivalent in bunch of other encodings like ISO-8859-1) so `file` will report it as such.

For your original problem, I really doubt encodings are involved at all but rather something else.
