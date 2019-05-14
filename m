From: "ggPeti" <ggPeti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pg_partman: init at 4.1.0
Date: Tue, 14 May 2019 16:56:03 +0000
Message-ID: <61503.c492321049@nixpkgs.nixlore.dev>
In-Reply-To: <61503@nixpkgs.nixlore.dev>
References: <61503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/61503#issuecomment-492321049
X-GitHub-Login: ggPeti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @thoughtpolice, I wanted to ask you for a review, but github overzealously did that (in my name, without my consent, nonetheless.) Still, please when you have the time, take a look, I've already tried it with postgresql 11 and it works like a charm.

Here's a short gif showing pg_partman built via this nix expression in a cluster where partitioning and retention was synced successfully from the master to the slaves:


![rdspg](https://user-images.githubusercontent.com/3217744/57716674-ccc39180-7679-11e9-9f4c-6ed6e6ac35bb.gif)
