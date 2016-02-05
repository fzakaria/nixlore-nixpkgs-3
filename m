From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws_shell: init at 0.1.0
Date: Fri, 05 Feb 2016 07:43:45 +0000
Message-ID: <12824.c180239345@nixpkgs.nixlore.dev>
In-Reply-To: <12824@nixpkgs.nixlore.dev>
References: <12824@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/12824#issuecomment-180239345
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests are failing because of a missing buildInput, mock.
