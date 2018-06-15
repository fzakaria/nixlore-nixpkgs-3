From: "purefn" <purefn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] Python package set: major updates
Date: Fri, 15 Jun 2018 17:49:19 +0000
Message-ID: <38483.c397695378@nixpkgs.nixlore.dev>
In-Reply-To: <38483@nixpkgs.nixlore.dev>
References: <38483@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/38483#issuecomment-397695378
X-GitHub-Login: purefn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The update from aniso8601 2.0.1 to 3.0.0 broke the tests for flask-restful. Unfortunately there isn't a newer release of flask-restful that is compatible, but there is a [change on the master branch](https://github.com/flask-restful/flask-restful/commit/54979f0a49b2217babc53c5b65b5df10b6de8e05) which fixes the tests. Perhaps we should disable the tests for flask-restful for now? Or patch flask-restful?
