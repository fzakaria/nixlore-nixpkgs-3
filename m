From: "deepfire" <deepfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vogl: init at 2016-05-13
Date: Tue, 21 Mar 2017 13:54:50 +0000
Message-ID: <24002.c288084997@nixpkgs.nixlore.dev>
In-Reply-To: <24002@nixpkgs.nixlore.dev>
References: <24002@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/24002#issuecomment-288084997
X-GitHub-Login: deepfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ndowens, I have fixed the issue -- thanks to ttuegel, who helped me realise that the underlying version of `qt5` has changed under the feet -- which explained why it built for me on the older version of `nixpkgs`.
