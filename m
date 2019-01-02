From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pango: 1.42.4 -> 1.43.0
Date: Wed, 02 Jan 2019 12:44:23 +0000
Message-ID: <53181.c450854614@nixpkgs.nixlore.dev>
In-Reply-To: <53181@nixpkgs.nixlore.dev>
References: <53181@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53181#issuecomment-450854614
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree. Sometimes we do use unstable versions – for example, when it brings such important feature as colour emoji and is stable enough. But in this case there are still some bugs from meson translation and no obvious benefit. For instance, it seems pc files’ `Requires` key are different; we might need to re-evaluate `propagatedBuildInputs`.
