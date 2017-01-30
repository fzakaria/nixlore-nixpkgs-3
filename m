From: "danbst" <danbst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nginx: Format the config file
Date: Mon, 30 Jan 2017 15:32:18 +0000
Message-ID: <22209.c276093652@nixpkgs.nixlore.dev>
In-Reply-To: <22209@nixpkgs.nixlore.dev>
References: <22209@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/22209#issuecomment-276093652
X-GitHub-Login: danbst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Nice! What about removing some blank lines, like `sed 'N; /^\s*\n$/d; P; D'` ?
