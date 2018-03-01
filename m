From: "Kaali" <Kaali@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xpdf is broken on darwin
Date: Thu, 01 Mar 2018 06:58:45 +0000
Message-ID: <34907.c369494987@nixpkgs.nixlore.dev>
In-Reply-To: <34907@nixpkgs.nixlore.dev>
References: <34907@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/34907#issuecomment-369494987
X-GitHub-Login: Kaali
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm just now solving a similar issue with wireshark. CMake version has to be quite high, and it has to be defined even before the project is defined. Similar patch was done here: https://github.com/NixOS/nixpkgs/commit/b693f989f65d55d2213c52b716cf26fe60e40ad0
