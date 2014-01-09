From: "wavewave" <wavewave@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ld on MacOS X 10.9 doesn't accept -E and -rpath options anymore
Date: Thu, 09 Jan 2014 21:31:46 +0000
Message-ID: <1157.c31978716@nixpkgs.nixlore.dev>
In-Reply-To: <1157@nixpkgs.nixlore.dev>
References: <1157@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/1157#issuecomment-31978716
X-GitHub-Login: wavewave
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@nougad,  I made gmp compliation work after including xcodebuild in native-darwin-cctools-wrapper. 

f5a72128df12568f9751d87059c578dfedddab7c
58f5dff22b7654a935b600b6b58d8065f938a18a
