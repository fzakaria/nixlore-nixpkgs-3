From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.flask-oldsessions: init at 0.10
Date: Sun, 15 Apr 2018 10:56:45 +0000
Message-ID: <38787.c381397343@nixpkgs.nixlore.dev>
In-Reply-To: <38787@nixpkgs.nixlore.dev>
References: <38787@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38787#issuecomment-381397343
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Those updating/modifying dependencies are also not going to make sure all dependents are going to work.

They usually should. But even if they don't, hydra will catch it shortly after.

> If you need a package, you need to maintain it, but typically also put in some effort to guarantee the entire dependency tree builds. This especially is lacking with the Python packages which are also tightly connected.

I and hopefully others would maintain it in the nixpkgs tree. Maintaining it as an overlay would make that harder and I don't see it as a big advantage.
