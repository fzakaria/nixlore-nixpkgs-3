From: "AdrianKoshka" <AdrianKoshka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Powershell installs x86_64 binary on AArch64
Date: Sun, 06 Jun 2021 19:43:10 +0000
Message-ID: <80523.c855451888@nixpkgs.nixlore.dev>
In-Reply-To: <80523@nixpkgs.nixlore.dev>
References: <80523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/80523#issuecomment-855451888
X-GitHub-Login: AdrianKoshka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aarch64 is a supported platform for powershell. Both on Windows and Linux. For instance, the latest powershell release v7.1.3 has powershell-7.1.3-linux-arm64.tar.gz . How much work would it to be to add the logic to download the aarch64 version of powershell?
