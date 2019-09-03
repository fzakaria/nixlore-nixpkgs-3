From: "alexarice" <alexarice@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dnnl: init at 1.0.2
Date: Tue, 03 Sep 2019 19:08:28 +0000
Message-ID: <68014.c527596870@nixpkgs.nixlore.dev>
In-Reply-To: <68014@nixpkgs.nixlore.dev>
References: <68014@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/68014#issuecomment-527596870
X-GitHub-Login: alexarice
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Removing the checkPhase did not fix the tests, should I just set `doCheck = false`?
