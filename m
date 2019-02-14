From: "vcanadi" <vcanadi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] pythonPackages.notedown: init at 1.5.1
Date: Thu, 14 Feb 2019 18:23:58 +0000
Message-ID: <55284.c463735890@nixpkgs.nixlore.dev>
In-Reply-To: <55284@nixpkgs.nixlore.dev>
References: <55284@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/55284#issuecomment-463735890
X-GitHub-Login: vcanadi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@Ma27 Warning is removed after adding `notebook` to propagated build inputs. I don't know why `withPackages` approach is causing collisions for python 2.7.
