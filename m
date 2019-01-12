From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python.pkgs.glances: add graph support
Date: Sat, 12 Jan 2019 16:44:49 +0000
Message-ID: <53847.c453762066@nixpkgs.nixlore.dev>
In-Reply-To: <53847@nixpkgs.nixlore.dev>
References: <53847@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53847#issuecomment-453762066
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

True, but
- the user has to know which package is needed for which functionality
- adding it to the environment is impure
- this is somewhat of a special case, since `glances` provides a binary (not sure why it is in `python-packages`, probably there is also a library part) and may not be part of a python environment
