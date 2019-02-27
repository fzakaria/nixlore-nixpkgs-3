From: "uri-canva" <uri-canva@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bazel-remote: init at 2019-01-12
Date: Wed, 27 Feb 2019 00:32:21 +0000
Message-ID: <53840.c467673111@nixpkgs.nixlore.dev>
In-Reply-To: <53840@nixpkgs.nixlore.dev>
References: <53840@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/53840#issuecomment-467673111
X-GitHub-Login: uri-canva
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Won't have time to debug why it's failing on Linux, but I changed the supported platforms to be only Darwin so we can still use it as it is now.
