From: "liff" <liff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] aspell: add all missing official dictionaries
Date: Sun, 17 Feb 2019 15:35:38 +0000
Message-ID: <53143.c464471288@nixpkgs.nixlore.dev>
In-Reply-To: <53143@nixpkgs.nixlore.dev>
References: <53143@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53143#issuecomment-464471288
X-GitHub-Login: liff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Would it be sufficient to restrict the version string to `[A-Za-z0-9_+.-]` instead of `.+` to keep the generated version entries within quotes?
