From: "A1ve5" <A1ve5@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] udocker: init at 1.1.1
Date: Fri, 02 Feb 2018 11:47:43 +0000
Message-ID: <34493.c362565633@nixpkgs.nixlore.dev>
In-Reply-To: <34493@nixpkgs.nixlore.dev>
References: <34493@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/34493#issuecomment-362565633
X-GitHub-Login: A1ve5
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bzizou, yes, to build the images we rely on external tools like Docker. However, when one run "udocker create xyz" the image should be already in local repo and Docker isn't necessary. Not sure if that was your question.
