From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sourcetrail (all versions) is now FOSS
Date: Wed, 27 Nov 2019 23:15:52 +0000
Message-ID: <74351.c559282209@nixpkgs.nixlore.dev>
In-Reply-To: <74351@nixpkgs.nixlore.dev>
References: <74351@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/74351#issuecomment-559282209
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally, you add `cmake` into `nativeBuildInputs` and see if it builds. Setup hook will set the appropriate phases for you. You might need to adjust `cmakeFlags`, and, likely, patch something as no-one knows how to write `CMakeLists.txt` correctly.
