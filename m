From: "changlinli" <changlinli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] ls4: init at 1.0
Date: Fri, 09 Aug 2019 21:26:51 +0000
Message-ID: <65619.c520069000@nixpkgs.nixlore.dev>
In-Reply-To: <65619@nixpkgs.nixlore.dev>
References: <65619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/65619#issuecomment-520069000
X-GitHub-Login: changlinli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mmahut Argh sorry it looks like on Mac `gcc` needs to be an explicit dependency whereas this is not the case on Linux. Can you run `build ls4` one more time? I don't have a Mac handy to test it unfortunately.
