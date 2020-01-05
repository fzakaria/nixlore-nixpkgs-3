From: "thefloweringash" <thefloweringash@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] glibc: fix cross compilation build failure
Date: Sun, 05 Jan 2020 08:47:33 +0000
Message-ID: <76972.c570890316@nixpkgs.nixlore.dev>
In-Reply-To: <76972@nixpkgs.nixlore.dev>
References: <76972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/76972#issuecomment-570890316
X-GitHub-Login: thefloweringash
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This change fixes the symptoms, but I'm really not sure of the cause. Why is the gcc 8 warning only showing up now? There's also some overlap with the `gdCflags`.
