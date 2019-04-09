From: "pedropombeiro" <pedropombeiro@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gomobile: init at 20190319-167ebed
Date: Tue, 09 Apr 2019 08:39:27 +0000
Message-ID: <59018.c481158486@nixpkgs.nixlore.dev>
In-Reply-To: <59018@nixpkgs.nixlore.dev>
References: <59018@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/59018#issuecomment-481158486
X-GitHub-Login: pedropombeiro
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks, you were right, I was using `composeXcodeWrapper` as a function because I wasn't passing the arguments. Fixed.
