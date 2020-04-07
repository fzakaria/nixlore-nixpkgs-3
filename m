From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] palp: correct metadata for repology
Date: Tue, 07 Apr 2020 22:47:05 +0000
Message-ID: <84666.c610657206@nixpkgs.nixlore.dev>
In-Reply-To: <84666@nixpkgs.nixlore.dev>
References: <84666@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/84666#issuecomment-610657206
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

unfortunately, it is not possible:

master:
```
  "palp": {
    "name": "palp-6d-2.1",
    "pname": "palp",
    "version": "6d-2.1",
```
using pname + version + name:
```
  "palp": {
    "name": "palp-6d-2.1",
    "pname": "palp",
    "version": "6d-2.1",
```
using pname+version only (this PR):
```
  "palp": {
    "name": "palp-2.1",
    "pname": "palp",
    "version": "2.1",
```
