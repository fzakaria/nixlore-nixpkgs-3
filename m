From: "GrahamcOfBorg" <GrahamcOfBorg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] heroku: 7.16.0 -> 7.18.2
Date: Sun, 25 Nov 2018 09:22:03 +0000
Message-ID: <50096.c441426660@nixpkgs.nixlore.dev>
In-Reply-To: <50096@nixpkgs.nixlore.dev>
References: <50096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/50096#issuecomment-441426660
X-GitHub-Login: GrahamcOfBorg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Success on x86_64-linux [(full log)](https://logs.nix.ci/?key=nixos/nixpkgs.50096&attempt_id=3843cd12-9092-49e6-b0be-00b36db30e1d)

Attempted: heroku

Partial log (click to expand)
```
cannot link '/nix/store/.links/1062qnd2kv0kf1fd7znh9rmnylh790lnn3pdkd97hj9zhdbw2gw2' to '/nix/store/1ljsxkg6xm5zfqfnhx70y85cwn0g7m4p-heroku-7.18.2/share/heroku/node_modules/osenv/package.json': No space left on device
cannot link '/nix/store/.links/1n12l9f270z14zlzmx0xrw5x6953m5qh83nhm2zdyjdf5yd9ysrm' to '/nix/store/1ljsxkg6xm5zfqfnhx70y85cwn0g7m4p-heroku-7.18.2/share/heroku/node_modules/@heroku-cli/plugin-container-registry-v5/commands/push.js': No space left on device
cannot link '/nix/store/.links/0w80li30dp8kcpnzasr758pn1sza7zllfzpxvrhxaxwd83n0fqda' to '/nix/store/1ljsxkg6xm5zfqfnhx70y85cwn0g7m4p-heroku-7.18.2/share/heroku/node_modules/@heroku-cli/plugin-status/lib/util.js': No space left on device
cannot link '/nix/store/.links/1nm00xsp198zvi3kypfhnlayxkmz81s68bdlckaf0k3hyzm7dfh7' to '/nix/store/1ljsxkg6xm5zfqfnhx70y85cwn0g7m4p-heroku-7.18.2/share/heroku/node_modules/@heroku-cli/plugin-pipelines/node_modules/rxjs/operator/reduce.js.map': No space left on device
cannot link '/nix/store/.links/129srcs5lsr1mfdkjybrdyk2yqvkg3qa5w9ck5df2x48qm5b1y4n' to '/nix/store/1ljsxkg6xm5zfqfnhx70y85cwn0g7m4p-heroku-7.18.2/share/heroku/node_modules/@heroku-cli/plugin-pipelines/node_modules/rxjs/_esm2015/operator/mergeMap.js': No space left on device
cannot link '/nix/store/.links/1rsl4548lxgx8m0pgf7zr59djana9l378fpkpgrdzjf50mbcrw9q' to '/nix/store/1ljsxkg6xm5zfqfnhx70y85cwn0g7m4p-heroku-7.18.2/share/heroku/node_modules/@heroku-cli/plugin-pipelines/node_modules/rxjs/_esm2015/observable/EmptyObservable.js': No space left on device
cannot link '/nix/store/.links/0jsnv0d1dsb018a45g3mwj2mfhg63bn49hrq3qns3gyskzvicck1' to '/nix/store/1ljsxkg6xm5zfqfnhx70y85cwn0g7m4p-heroku-7.18.2/share/heroku/node_modules/@heroku-cli/plugin-pipelines/node_modules/rxjs/observable/ArrayLikeObservable.d.ts': No space left on device
cannot link '/nix/store/.links/1qqykj37z5h9kvc95403rc902k78k9xhqvyp2i135gb967p8y5vj' to '/nix/store/1ljsxkg6xm5zfqfnhx70y85cwn0g7m4p-heroku-7.18.2/share/heroku/node_modules/@heroku-cli/plugin-auth/node_modules/date-fns/lastDayOfYear/index.d.ts': No space left on device
cannot link '/nix/store/.links/1qqykj37z5h9kvc95403rc902k78k9xhqvyp2i135gb967p8y5vj' to '/nix/store/1ljsxkg6xm5zfqfnhx70y85cwn0g7m4p-heroku-7.18.2/share/heroku/node_modules/@heroku-cli/plugin-auth/node_modules/date-fns/esm/lastDayOfYear/index.d.ts': No space left on device
/nix/store/1ljsxkg6xm5zfqfnhx70y85cwn0g7m4p-heroku-7.18.2
```
