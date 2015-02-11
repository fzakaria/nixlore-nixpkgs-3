From: "vandenoever" <vandenoever@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: failing test in coreutils
Date: Wed, 11 Feb 2015 16:54:30 +0000
Message-ID: <6306.c73917292@nixpkgs.nixlore.dev>
In-Reply-To: <6306@nixpkgs.nixlore.dev>
References: <6306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/6306#issuecomment-73917292
X-GitHub-Login: vandenoever
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

aea1254f96b068d370cb0dbc16638e7cef8ba84c seems to be the first problematic commit. The preceding commit, c45372f038bc89c69390bdbc6a4b0bfdb63b1423 can install coreutils, but it might have been retrieved from a binary cache.
