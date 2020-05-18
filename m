From: "SCOTT-HAMILTON" <SCOTT-HAMILTON@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] otpgen: init at 97c7aa
Date: Mon, 18 May 2020 12:22:36 +0000
Message-ID: <87887.c630146293@nixpkgs.nixlore.dev>
In-Reply-To: <87887@nixpkgs.nixlore.dev>
References: <87887@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/87887#issuecomment-630146293
X-GitHub-Login: SCOTT-HAMILTON
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I failed moving to system cereal library. The author pointed out that some libs were modified so maybe this is the reason. He also pointed out that the boost stuff could be moved to c++17 goodies. 
There also are libs that aren't yet in nixpkgs such as https://github.com/glassechidna/zxing-cpp/. 
For those, I'll see what I can do to package them.
