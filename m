From: "the-kenny" <the-kenny@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: android-studio can't work with read-only sdk from nixstore
Date: Sat, 23 Apr 2016 08:31:44 +0000
Message-ID: <14903.c213693503@nixpkgs.nixlore.dev>
In-Reply-To: <14903@nixpkgs.nixlore.dev>
References: <14903@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/14903#issuecomment-213693503
X-GitHub-Login: the-kenny
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Good to hear you got it working! I wonder why android-studio even needs writable paths. Things like react-native work just fine. Did you try if the fhsUserEnv allows you to install other sdk packages via the `android` tool?
