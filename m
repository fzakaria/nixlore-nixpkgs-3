From: "justinwoo" <justinwoo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fix fetchFromGitLab to use repository archive downloads
Date: Sun, 30 Dec 2018 17:20:31 +0000
Message-ID: <53073.c450574631@nixpkgs.nixlore.dev>
In-Reply-To: <53073@nixpkgs.nixlore.dev>
References: <53073@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53073#issuecomment-450574631
X-GitHub-Login: justinwoo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This bug does mean that not only would I have to override melpa packages, but any and all GitLab packages where I run into issues like this one. I don't see the usefulness of using a "guaranteed stable" API where bugs are never fixed.
