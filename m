From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Mon, 18 May 2020 13:37:53 +0000
Message-ID: <87887.c630188704@nixpkgs.nixlore.dev>
In-Reply-To: <87887@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#issuecomment-630188704
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The zxing-cpp lib is not really suitable for being added to nixpkgs as explained here https://github.com/NixOS/nixpkgs/pull/88065#issuecomment-630166844. So our best choice is to keep the bundled zxing-cpp for the moment.
