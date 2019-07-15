From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] localstack: init at 0.9.6
Date: Mon, 15 Jul 2019 13:55:43 +0000
Message-ID: <64760.c511412536@nixpkgs.nixlore.dev>
In-Reply-To: <64760@nixpkgs.nixlore.dev>
References: <64760@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64760#issuecomment-511412536
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> ya i saw the right way to do it halfway through. will fix more of that later. im more caught on, how to run npm install as post install step.

Don't. You can probably symlink to a package in `nodePackages`.
