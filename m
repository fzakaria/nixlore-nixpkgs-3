From: "erictapen" <erictapen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/29] Add Mastodon package and module
Date: Wed, 01 Apr 2020 10:12:19 +0000
Message-ID: <78810.c607160958@nixpkgs.nixlore.dev>
In-Reply-To: <78810@nixpkgs.nixlore.dev>
References: <78810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78810#issuecomment-607160958
X-GitHub-Login: erictapen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Apparently Ruby gems can be unpublished? I can't download `sidekiq-unique-jobs-6.0.18.gem` anymore, but putting a `6.0.19` in the URL works.

```
trying https://rubygems.org/gems/sidekiq-unique-jobs-6.0.18.gem
  % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
                                 Dload  Upload   Total   Spent    Left  Speed
^M  0     0    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0^M  0     0    0     0    0  >
curl: (22) The requested URL returned error: 403 Forbidden
error: cannot download sidekiq-unique-jobs-6.0.18.gem from any mirror
```

Edit: Thanks for fixing :)
