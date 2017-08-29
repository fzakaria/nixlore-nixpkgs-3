From: "moaxcp" <moaxcp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 17.03 channel asks user to install unavailable and outdated version of oraclejdk8
Date: Tue, 29 Aug 2017 01:25:53 +0000
Message-ID: <28632.c325527640@nixpkgs.nixlore.dev>
In-Reply-To: <28632@nixpkgs.nixlore.dev>
References: <28632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/28632#issuecomment-325527640
X-GitHub-Login: moaxcp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure how it works. According to [this](https://www.java.com/en/download/faq/release_dates.xml) update 144 is a limited update where update 141 is a critical update. I think the only way to follow the vendor's advice is to create a packageOverride for oraclejdk8.
