From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Provide builder or tool for Electron
Date: Tue, 27 Nov 2018 23:43:09 +0000
Message-ID: <46382.c442261534@nixpkgs.nixlore.dev>
In-Reply-To: <46382@nixpkgs.nixlore.dev>
References: <46382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/46382#issuecomment-442261534
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Slight aside to the main concern of electron's own challenges. This may be misguided as I only stumbled on this while looking into packaging an Electron app for use on both NixOS/macOS and lack much sense of the pressures shaping the expressions in existing packages.

I see some repetitious work in packages already producing desktop apps for both platforms, which makes me think there may be one or a few missing abstractions/patterns between mkDerivation and something I can imagine the Electron-app-builder sitting atop neatly. An Electron builder might be an ideal time to iron out those patterns/abstractions (before the current patterns spread further...), especially since I imagine Electron apps are a large share of the in-demand cross-platform GUI apps.
