From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] alkimia: 7.0.1 -> 8.0.1, new url
Date: Fri, 10 May 2019 21:32:59 +0000
Message-ID: <60041.c491436592@nixpkgs.nixlore.dev>
In-Reply-To: <60041@nixpkgs.nixlore.dev>
References: <60041@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/60041#issuecomment-491436592
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like QtWebKit can't be avoided here: https://github.com/KDE/alkimia/blob/3cb9256e01865bd5f7d0c86058bc59e2dd7f491c/CMakeLists.txt#L70

@GrahamcOfBorg build libsForQt5.alkimia
