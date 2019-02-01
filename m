From: "costrouc" <costrouc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [WIP] jupyter editor including extensions
Date: Fri, 01 Feb 2019 19:38:58 +0000
Message-ID: <50858.c459842758@nixpkgs.nixlore.dev>
In-Reply-To: <50858@nixpkgs.nixlore.dev>
References: <50858@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50858#issuecomment-459842758
X-GitHub-Login: costrouc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@MMesch thanks for posting here! I was looking at your work over the weekend and I REALLY appreciate it. Wish that I had more time at the moment to help with that specific project. Yes when I was working it on it in the past I too remember `jupyter labextension install` to be the step that is going to be really hard to deal with. If I understand it correctly you install a set of extensions say `jupyterlab-git, jupyterlab-xkcd, jupyterlab-toc, jupyterlab-latex`. The easy part is that several of these extensions require python packages installed. But the **hard** part is that jupyter will download the npm packages for each of these extensions and compile then with yarn into a `static` folder. This means that a unique `yarn install` build is needed for every subset of packages a user wants of the jupyterlab extension ecosystem.  @MMesch does this state the hard part of the problem?

I have some connections with jupyterlab development and I would like to talk to the people there about this problem.
