From: "zx2c4" <zx2c4@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireguard doesn't bring up peers
Date: Wed, 05 Feb 2020 11:18:03 +0000
Message-ID: <63869.c582361116@nixpkgs.nixlore.dev>
In-Reply-To: <63869@nixpkgs.nixlore.dev>
References: <63869@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/63869#issuecomment-582361116
X-GitHub-Login: zx2c4
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> because NixOS hackers are far less likely to already be familiar with the WG_ENDPOINT_RESOLUTION_RETRIES

This is not a reason to script things improperly. Familiarize yourself and use the right tool for the task.

> "permanent" resolution failures aren't necessarily permanent in the broader sense;

If your resolver is configured correctly, you should be able to distinguish between "domain record doesnt exist on the internet" and "dont have a responding dns resolver yet".
