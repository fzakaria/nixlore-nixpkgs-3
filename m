From: "mawis" <mawis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: GitLab service doesn't work on 19.09 if deployed by NixOps
Date: Mon, 23 Sep 2019 17:57:40 +0000
Message-ID: <68841.c534213121@nixpkgs.nixlore.dev>
In-Reply-To: <68841@nixpkgs.nixlore.dev>
References: <68841@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/68841#issuecomment-534213121
X-GitHub-Login: mawis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed it could be that I had the message of having different `user` and `databaseUsername`at the beginning and addressed that first. Changing the database back to `127.0.0.1` probably was at a later step and I just kept the changed username at that later stage.

Thanks for the feedback.
