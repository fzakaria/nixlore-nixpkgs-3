From: "joachifm" <joachifm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ANTs: init at 2.1.0 (0gyys1lf) and update ITK accordingly
Date: Sat, 01 Jul 2017 18:40:26 +0000
Message-ID: <23376.c312448810@nixpkgs.nixlore.dev>
In-Reply-To: <23376@nixpkgs.nixlore.dev>
References: <23376@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/23376#issuecomment-312448810
X-GitHub-Login: joachifm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like this will attempt to access the network during the build, thus failing if the sandbox is enabled: https://hydra.nixos.org/build/54976336
