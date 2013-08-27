From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add The Little Brother's Database (lbdb) package
Date: Tue, 27 Aug 2013 15:15:42 +0000
Message-ID: <869.c23344557@nixpkgs.nixlore.dev>
In-Reply-To: <869@nixpkgs.nixlore.dev>
References: <869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/869#issuecomment-23344557
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@j4: It looks like you are using tabs for indent. The coding style suggests to use 2 spaces per indent. Could you fix that?

Also, for small changes like these, it's OK (or preferred, IMHO) to squash the commits together ("git rebase -i origin/master") so that the git history is easier to read (less noise).
