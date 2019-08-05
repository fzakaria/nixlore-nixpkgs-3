From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] coinomi: init at 1.0.11
Date: Mon, 05 Aug 2019 16:28:42 +0000
Message-ID: <66083.c518304555@nixpkgs.nixlore.dev>
In-Reply-To: <66083@nixpkgs.nixlore.dev>
References: <66083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/66083#issuecomment-518304555
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

seems like it tries to do a "smart" bootstrapping process and download some needed executables. However, from my own testing, it seems to overwrite that directory and then fails to download the needed executables.
