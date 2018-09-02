From: "leo60228" <leo60228@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] msbuild: init at 15.6
Date: Sun, 02 Sep 2018 01:53:52 +0000
Message-ID: <43680.c417899224@nixpkgs.nixlore.dev>
In-Reply-To: <43680@nixpkgs.nixlore.dev>
References: <43680@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/43680#issuecomment-417899224
X-GitHub-Login: leo60228
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is weird. Can you try running `dotnet restore`? The Xamarin.Mac errors are expected, they require macOS. To run the compiled program on Linux, I believe you'll have to pass `-gtk` to `dotnet new`, I don't have access to NixOS to test (graphics drivers decided to break separately on all my computers, have just been using Windows because I don't have time to debug right now).
