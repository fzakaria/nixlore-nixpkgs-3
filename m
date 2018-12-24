From: "Shamash2014" <Shamash2014@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nvidia, Bumblebee, Hybrid Graphics, Nothing Working on NixOS 17.03
Date: Mon, 24 Dec 2018 21:07:20 +0000
Message-ID: <24711.c449771314@nixpkgs.nixlore.dev>
In-Reply-To: <24711@nixpkgs.nixlore.dev>
References: <24711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/24711#issuecomment-449771314
X-GitHub-Login: Shamash2014
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey @zfnmxt I have the very same error whenever I try to setup dynamic mode nvidia prime. In journal ctl I have a failed glx extension setup due to nvidia drivers. Modesetting or intel drivers work just fine. Is there any good way of setting up nvidia cards with dynamic prime? My laptop is MSI GE63VR
