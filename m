From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] borgbackup: Improve documentation
Date: Thu, 02 Apr 2020 11:42:23 +0000
Message-ID: <83529.c607794132@nixpkgs.nixlore.dev>
In-Reply-To: <83529@nixpkgs.nixlore.dev>
References: <83529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/83529#issuecomment-607794132
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This broke eval on master because of the `''` in the comment being interpreted as the end of the literal example.
