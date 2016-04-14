From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/10] Search path fixes, v2
Date: Thu, 14 Apr 2016 16:53:36 +0000
Message-ID: <14694.c210046741@nixpkgs.nixlore.dev>
In-Reply-To: <14694@nixpkgs.nixlore.dev>
References: <14694@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/14694#issuecomment-210046741
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Notice that you can do it already -- just use `makeLibraryPath`, `makeBinPath` or `makeSearchPathOutputs "needed/path" ["neededOutput"]` (the latter will be replaced in this PR -- ping me to include an update).

EDIT: That is, if you aren't talking about `getOutput`.
