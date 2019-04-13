From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.weasyprint: init at 45
Date: Sat, 13 Apr 2019 21:36:43 +0000
Message-ID: <57377.c482891907@nixpkgs.nixlore.dev>
In-Reply-To: <57377@nixpkgs.nixlore.dev>
References: <57377@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/57377#issuecomment-482891907
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda : nice - was working on a fix myself - will drop that commit - but I'm also finding `pythonPackages.qiskit` and `pythonPackages.pygal` which depend on _it_ are failing to build now. Should have a PR soon.
