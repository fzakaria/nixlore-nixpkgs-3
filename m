From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Fix Leksah
Date: Tue, 31 Mar 2015 14:50:54 +0000
Message-ID: <7063.c88117660@nixpkgs.nixlore.dev>
In-Reply-To: <7063@nixpkgs.nixlore.dev>
References: <7063@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7063#issuecomment-88117660
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After some thinking I've reworked the wrapper, removing `packages` input -- it seems to be not needed.
