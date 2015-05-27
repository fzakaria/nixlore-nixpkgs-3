From: "abbradar" <abbradar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Wine: add several dependencies
Date: Wed, 27 May 2015 12:30:30 +0000
Message-ID: <7234.c105890005@nixpkgs.nixlore.dev>
In-Reply-To: <7234@nixpkgs.nixlore.dev>
References: <7234@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/7234#issuecomment-105890005
X-GitHub-Login: abbradar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I revisited this and think this should be redone adding all optional dependencies and `withX` flags with reasonable defaults. Unfortunately, scripts for Wine are a bit complex now and I don't have time to do things properly until somewhere June. Closing for now.
