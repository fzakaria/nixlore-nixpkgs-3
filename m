From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.pamela: init at 0.3.0
Date: Tue, 06 Dec 2016 13:58:10 +0000
Message-ID: <20945.c265155672@nixpkgs.nixlore.dev>
In-Reply-To: <20945@nixpkgs.nixlore.dev>
References: <20945@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/20945#issuecomment-265155672
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Please see fc9e65c5589d5aa2443a1be75794ec0a5bcb2ea1. As you can see, I modified your version slightly. The source archive doesn't contain any tests. In that case we set `doCheck = false;` and leave a comment.
