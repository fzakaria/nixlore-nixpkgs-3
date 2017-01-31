From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Allow specifying interface for default gateway
Date: Tue, 31 Jan 2017 23:05:12 +0000
Message-ID: <21875.c276522488@nixpkgs.nixlore.dev>
In-Reply-To: <21875@nixpkgs.nixlore.dev>
References: <21875@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/21875#issuecomment-276522488
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Test cases should be okay (I haven't tried but think I can handle) however first I want to understand `functor` and `typeMerge` -- I'm unsure what purpose they serve in the module system (i.e. when do we need to merge types?).
