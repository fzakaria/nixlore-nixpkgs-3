From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Which Chromium flavors to build on Hydra?
Date: Thu, 03 Dec 2020 12:10:31 +0000
Message-ID: <82443.c737902889@nixpkgs.nixlore.dev>
In-Reply-To: <82443@nixpkgs.nixlore.dev>
References: <82443@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/82443#issuecomment-737902889
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The situation has significantly improved since I opened this issue and (IMO) we can close it now :tada:

We currently build the following on Hydra:
- `chromium`: With VA-API and Ozone support now :)
- `ungoogled-chromium` (should also support VA-API and Ozone)
