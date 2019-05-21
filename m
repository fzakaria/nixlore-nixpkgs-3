From: "tomberek" <tomberek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtcreator: 4.6.2 -> 4.9.0
Date: Tue, 21 May 2019 14:36:16 +0000
Message-ID: <61453.r240090070@nixpkgs.nixlore.dev>
In-Reply-To: <61453@nixpkgs.nixlore.dev>
References: <61453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61453#pullrequestreview-240090070
X-GitHub-Login: tomberek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Builds and runs on Ubuntu, but requires something like:
```
env LD_LIBRARY_PATH=/nix/store/ggnnq21w3bwxaw5hjl7clmwv2dvs9dy4-qtbase-5.12.0/lib ./results/qtcreator/bin/qtcreator
```
