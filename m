From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.monkeyhex: init at 1.7.1
Date: Wed, 17 Jul 2019 21:00:03 +0000
Message-ID: <64998.r263312114@nixpkgs.nixlore.dev>
In-Reply-To: <64998@nixpkgs.nixlore.dev>
References: <64998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/64998#pullrequestreview-263312114
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would also switch the position of src and propagatedBuildInputs.

I prefer this because src is usually fixed in size, if you were to have more dependencies such https://github.com/NixOS/nixpkgs/pull/64996/files then it's nice to have that farther down. Idk, really just a consistency thing :)
