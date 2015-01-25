From: "cstrahan" <cstrahan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tracking version on the channel
Date: Sun, 25 Jan 2015 00:15:50 +0000
Message-ID: <3609.c71344236@nixpkgs.nixlore.dev>
In-Reply-To: <3609@nixpkgs.nixlore.dev>
References: <3609@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/3609#issuecomment-71344236
X-GitHub-Login: cstrahan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

While not it's not ideal, this is how I find the commit:
- `curl -L https://nixos.org/channels/nixos-unstable/src-url`
- In a browser, go to the url
- Click the "Inputs" tab
- See the "Revision" column
