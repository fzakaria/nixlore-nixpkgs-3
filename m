From: "FlorianFranzen" <FlorianFranzen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 18.03: ntpd fails to shutdown properly
Date: Wed, 05 May 2021 22:35:01 +0000
Message-ID: <38627.c833093300@nixpkgs.nixlore.dev>
In-Reply-To: <38627@nixpkgs.nixlore.dev>
References: <38627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/38627#issuecomment-833093300
X-GitHub-Login: FlorianFranzen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@thoughtpolice This has been an issue for me as well on 20.09. Furthermore ntpd would just stop syncing all together just leaving a `kernel reports TIME_ERROR: 0x41: Clock Unsynchronized` in the logs. I switched to `timesyncd` for the time being and I lack the resources to investigate this any further at the moment.
