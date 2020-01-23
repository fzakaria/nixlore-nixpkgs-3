From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] aws-sam-cli: 0.34.0 -> 0.40.0
Date: Thu, 23 Jan 2020 22:01:53 +0000
Message-ID: <78281.c577898009@nixpkgs.nixlore.dev>
In-Reply-To: <78281@nixpkgs.nixlore.dev>
References: <78281@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/78281#issuecomment-577898009
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
builder for '/nix/store/z4a53f2b0afbkh96x291mnxcr8mrmzgv-python2.7-moto-1.3.14.drv' failed with exit code 1; last 10 log lines:
  moto/xray/mock_client.py                                  39      3    92%
  moto/xray/models.py                                      146     18    88%
  moto/xray/responses.py                                    99     40    60%
  moto/xray/urls.py                                          4      0   100%
  --------------------------------------------------------------------------
  TOTAL                                                  35328   2895    92%
  ----------------------------------------------------------------------
  Ran 2663 tests in 552.866s

  FAILED (SKIP=3, errors=15)
cannot build derivation '/nix/store/7hx3bv98q66rd6wlhi05kshrlpqlljkc-python2.7-celery-4.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dnrj5ga3l8x453xn2q7v4i9zrawjaqnk-python2.7-pandas-0.24.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/wwhpnn4nx0j2n6m7mn5acfn8nl6yjr08-python2.7-CNVkit-0.9.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hmdq4rb3rinc6v28ab3jlg5k3m1y9vnb-python2.7-bkcharts-0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9xkrgyq4aq30cwna1kgd9252zy1jwj6g-python2.7-djmail-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jma1gg25q1l1dvaahdd6zkydjqjq0bik-python2.7-drms-0.5.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/yijb536bqyysqsh5dxc2zwn3s0r702gi-python2.7-fastparquet-0.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/zghgkbbl0fn6rwzvv6jrvx64f1zr6r0k-python2.7-flammkuchen-0.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5l5ybwh5la1wvg7043mqhixvxyd420nz-python2.7-geopandas-0.6.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/588ac7q04agb3kk1fjcj526p0a507s6c-python2.7-holoviews-1.12.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qm6pzrvr0z2s3344wphfwlvj0r8skf49-python2.7-imbalanced-learn-0.4.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j2y3cc8kiar9x80w1vx68gw487lag977-python2.7-mapsplotlib-1.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a9kkxmcl5mz8ksr00icf7l38ab870iny-python2.7-pyarrow-0.15.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i7x8vsxsia03g8xq7z3xxw4xhdg6288l-python2.7-pytrends-4.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c3y1v20mbnhqf1qaafrrwkck5kxl6pzx-python2.7-quandl-3.4.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5msixbm7z4pm7qhzar1lksnj10l82s5w-python2.7-seaborn-0.9.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/kzf46haiyzq02182fbx11l83rhw02ggl-python2.7-statsmodels-0.10.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9h7ny7nr8v0v8d0yjk7513xcy7hs6c78-python2.7-tablib-0.12.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5gh5pr867d0rvz9l2ifj6dwls8vvn5qy-python2.7-trackpy-0.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/9zb9kcaam83bjgx4hhfkdf8lmn8mkdhq-python2.7-vega-2.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rnd6lr83gjibjp2w96v752vlamdwlhg9-python2.7-vega_datasets-0.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4dgpn6rhqb6b26mq5d5nbdjr8j4qhhqq-python2.7-vidstab-1.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fn80q0khbhxv2gv1dhk1v74ww6bnanyz-python2.7-awkward-0.12.19.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/0sw4gd2iqgcm9kd57c1csj3b0jhi0q56-python2.7-cufflinks-0.16.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/b6rncm5p2a194zkbhvj96dwyxcrsgm3c-python2.7-nbsmoke-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0r58gnwlbh8103fc8w6dynjqwgd7c10v-python2.7-poretools-unstable-2016-07-10.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/x61g0lj450ffsmqw7rgmd66rzva5v0ix-python2.7-snowflake-connector-python-2.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gzdn1107p009fmwfrj98f5janx48s2ly-python2.7-colorcet-2.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/cilbzwyl8vs83m33l8n37ssjhm48pcd3-python2.7-snowflake-sqlalchemy-1.1.17.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xdcdpjh52hddqixa77bl4cbrq177p65y-python2.7-uproot-methods-0.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/gks45k0n5agqzmmn09lkgnd9l9f2h3a4-python2.7-hvplot-0.5.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/5xw5hpjry2qb26shb382rvrqnnm97gvb-python2.7-uproot-3.11.0.drv': 3 dependencies couldn't be built
builder for '/nix/store/hi69q80bkbp68bvpiywfjm0z55ji435h-python3.7-moto-1.3.14.drv' failed with exit code 1; last 10 log lines:
  moto/xray/mock_client.py                                  39      3    92%
  moto/xray/models.py                                      146     18    88%
  moto/xray/responses.py                                    99     40    60%
  moto/xray/urls.py                                          4      0   100%
  --------------------------------------------------------------------------
  TOTAL                                                  35325   2996    92%
  ----------------------------------------------------------------------
  Ran 2663 tests in 500.424s

  FAILED (SKIP=4, errors=20)
cannot build derivation '/nix/store/f2bj2vpj8p38nn7gcsx9sci0zpf11wnm-python3.7-buildbot-2.5.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/qmn14ddz3xdavlasdcrxq6y03gw8rlz0-python3.7-celery-4.4.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/pgg1kqyzcd4qxcd5yia1ad6ivrf5pcvm-python3.7-pandas-0.25.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/k8ycz63j79f1k91qb8clv8jyfsxp48m5-paperwork-1.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fhfzwgvykgifs3kqkm7b1jpnv2b80h03-python3.7-CNVkit-0.9.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/kh56v3x9j91i8m549xwxj7zyy7srpvcw-python3.7-acoustics-0.2.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/b6cwz8461a8i83vrjxfh6hw5laz1g2wi-python3.7-apache-airflow-1.10.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bb1fhx61nksdwzj3gzz96jyhljc8f7la-python3.7-atomman-1.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/m1f75kssva7ywxxbaa0xayfm9gwrzi5d-python3.7-bkcharts-0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7llk1l2y0c1vddpls5vd4hzaq8h8q3jp-python3.7-csvs-to-sqlite-1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rbcpv7vhfvjgsj8mbsrd1irnmrxqk39m-python3.7-djmail-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3k8089bs6wpnpjz0yapkxs8i0mrfqv1m-python3.7-drms-0.5.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/3vva8751ycpb091313hb2pv5x8ivvcrx-python3.7-fastparquet-0.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jzqcs3pd642cz6xqgx8ymfkl6qn05fmi-python3.7-flammkuchen-0.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c70dw6rz6mrfb1zldqj0y99xhcwvs6r7-python3.7-geopandas-0.6.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/8pr96xnjvm6w7mpqjqr153f0kcyxa871-python3.7-google-cloud-monitoring-0.34.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/a2m7k31l4y7kylxgsva6v51x18sqjqqn-python3.7-holoviews-1.12.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/n3xyi46v3hmhxr2q7ghkkkg8mzwzlnpd-python3.7-imbalanced-learn-0.6.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0rkvq30mq051v6sbk55wpsnx2p152f6q-python3.7-mesa-unstable-2019-12-09.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ww20481k5s26amah8aw7g3df21sqvmpk-python3.7-partd-1.1.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/di8r2nrzghdc35qzp9464fjlham95m12-python3.7-phik-0.9.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/ikg6ckiv2cfm5rs4j670dyx8n3fij1pz-python3.7-pvlib-0.7.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jyq2kba1876jmisch3f3f0kvbw3rvf3g-python3.7-pyarrow-0.15.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4bnk1dxvwsmdr475swivbnnmzqj5yb7c-python3.7-pybids-0.10.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/hipwbh5lhzz4jxqyyq4q8i307lmhvjdc-python3.7-pymatgen-2019.12.22.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nj1n6gayls3ykv9p7ibvsfzlcxjgxm0g-python3.7-pymc3-3.8.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/542kdif0ycj6mhy8lj1dgjwj4jsmd9l9-python3.7-python3.7-buildbot-2.5.1-with-plugins.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vxndk908z6kc15g3lv4h46h1qhpmysnn-python3.7-python3.7-buildbot-2.5.1-with-plugins.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/paymn6sszpjimpx0j2c6pvj9jh1kqch3-python3.7-pytrends-4.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nj6ln7i0mhvknpdsklz1lgsq87qksw7w-python3.7-quandl-3.4.6.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fhrw2y81zmcnh451ykic8radvqp77p9f-python3.7-rpy2-3.2.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d68dmrzwjp24knnld1hlcm2ybvz1bbw3-python3.7-scikit-bio-0.5.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/raypdjvv93kyy7nkq3kl1dkdjr4cc3yq-python3.7-seaborn-0.9.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7ihrzdmslrqvg5hxrw7v6acj1jj9ci5z-python3.7-sentry-sdk-0.13.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vlawl65nqnn3cgwhs5blqjdwvv6fvng9-python3.7-srht-0.54.4.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/1946nr7ryfc0bnkchkwmfbqk3hvc2b8d-python3.7-statsmodels-0.10.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c0z9lamsmhjmg8663cxcn79l0j5scgwa-python3.7-tablib-0.12.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/bgxnn9q180nwcjq7jn06ph939hh5fbj6-python3.7-trackpy-0.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/82vr4kfk18hy2zdcc30abxr3w3a53wb4-python3.7-vega-2.6.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/amrfgs9ccyq3ar7yyrrg9qvf1i4ga5sp-python3.7-vega_datasets-0.8.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/fca7qmhiwdc17jhmr3fi8mpd90cgdzli-python3.7-vidstab-1.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4y90ndidm0f415p3avw6vwn2jqw23wf6-python3.7-xarray-0.14.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5w422dli3b9g2k73db83anj38jlj9vdj-python3.7-xgboost-0.90.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/xgvqd3isi29xqnhz3bpkp3bhh406p8q0-visidata-1.5.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/d074f1wdfmff5mxhshb4avrd4g2yhy0l-python3.7-altair-4.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f0avb13yhjwgifhlfypb089wi3plli1w-python3.7-arviz-0.5.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gpcdij23j46kxm8yg6nghhh22wzgwlma-python3.7-awkward-0.12.19.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/xrppsza53s8c8admggr3l59c12psrv7y-python3.7-buildsrht-0.48.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/cl297d2i3cjz9yzix53wwwkvgs91z08j-python3.7-cufflinks-0.16.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/pwhwpijw3d5fp5d1q0gsg9ympydk9mqs-python3.7-dask-2.9.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/f5apxwm4yzxi8p4c6x7m10cgsk2ksgiq-python3.7-dispatchsrht-0.12.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/i5b0pbmdc53p5nx96wirqxplifrsmhbn-python3.7-google-cloud-bigquery-1.23.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/18ypm373cqq8cr7xlr2ihc6qhfp3rgg3-python3.7-ibis-framework-1.2.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/gvvxkfjm6w1a6v95h979a73xymn1bspp-python3.7-lammps-cython-0.5.7.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/j2r31bad29ps23yij63g5whdql50q7lc-python3.7-listssrht-0.38.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mzbkcrppzbd2fn332zh5004bw08dsqjm-python3.7-mansrht-0.13.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/vbw0paflkh8811mxy3rg2rpwvm1832fl-python3.7-metasrht-0.37.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p3as83xrzbmyyg55ikcw3pgzsnkk71xw-python3.7-nbsmoke-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7y83qkin7j2chlmiqripjq2a9nc572gd-python3.7-nipype-1.3.1.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mj2hq02qrni4p4kd0ha9aw2pymdi60bk-python3.7-optuna-0.19.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/mwi07905pqab62f3q32b3n6kn8pkn5iz-python3.7-osmnx-0.9.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/sjs9ig2avdavsd0jqw1gwj797f30rkpr-python3.7-pastesrht-0.7.3.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/11689vbc44zw5hmzwa0iapnabra4gw20-python3.7-pymatgen-lammps-0.4.5.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/7j2xj3c9k0rr4xl08fzd34s7wfsr7pa8-python3.7-sumo-1.0.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/r14iimq9ssffj0k7k5glk6g73m1bbniv-python3.7-todosrht-0.51.13.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/928dbn36r4mn3fs1iqbxmvjsgnw8immw-python3.7-wrf-python-1.3.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/skyg9cdxp1hn0xcd2qfgywcpk4mak9cw-tebreak-1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/incbqk6jx92k01v6zprazsw7iii38qx2-python3.7-colorcet-2.0.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/5r56mxasvwwn6h8hnmmab9bdl7nz6sl9-python3.7-dask-glm-0.2.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/48xa4ybpv8rqwz4fn3l1fplrhd2javn1-python3.7-dftfit-0.5.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/ja09i8bffwfamyy86z905zyncfk5ri5q-python3.7-distributed-2.9.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/mhnbwaqc6vk1zj2w5yq0k4m7qqj1rxrq-python3.7-pyFFTW-0.11.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/p4lircjnj3zh55ls2kcnjnncfzvf6zgy-python3.7-scikit-image-0.16.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/c5xybvzkyy52qr8dxiz43n52458blbxy-python3.7-scmsrht-0.16.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/zzs7wm2d3ildkc7j3yr3k6h7whwjlwlb-python3.7-uproot-methods-0.7.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/535kdjpwnx0ymdmrcpria106vqca3wzy-streamlit-0.50.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/rm2lx1gpdhvcbjgaj964zpc88w2x0ds0-caffe-1.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/il9b4jlg39n3p6wxc03qryggyfngrljk-python3.7-PIMS-0.4.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/dhan3fpn6ldx7sdhl61ks032260i7r8b-python3.7-aplpy-2.0.3.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/l5ws7fb6m8ql8l9v3nfwfv7d2w0wl71x-python3.7-dask-jobqueue-0.7.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/44kp6kjwxpadkz1y5lkipr29szyiny7z-python3.7-dask-ml-1.2.0.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/6l2q108xs7cnzbkcin7n12d2q9bvpm8n-python3.7-dask-mpi-2.0.0.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/1xs9p9qigi3lpvnv73mggamr0b7xm528-python3.7-dask-xgboost-0.1.9.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/mg6njacbdfz9bd55596jsxvalkrd2dn6-python3.7-datashader-0.9.0.drv': 8 dependencies couldn't be built
cannot build derivation '/nix/store/vnshwsa27kwj2wz3pb5zc3w6533l60n5-python3.7-gitsrht-0.35.6.drv': 2 dependencies couldn't be built
cannot build derivation '/nix/store/bfswnzvddwcld3lfqyf498fik0v53f8k-python3.7-glymur-0.8.18.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/4nk1ps4ygmj528qvdcvn0j6nal88q733-python3.7-hvplot-0.5.2.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/lpqi5wjcbhw6icdfbiv733dh53c9fiqm-python3.7-image-match-1.1.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/lr0xw4hxp38viizavpxf6c430yid5mar-python3.7-imgaug-0.3.0.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/nflfyh5xcd6rrq3q6cj45c3515akhpl5-python3.7-rl-coach-1.0.1.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/szjl1mpx7s53x08y3pjfayfi8d80qr59-python3.7-runway-python-0.5.9.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/jz4w6cqpsy9npxp2n1gx0x0kz1pr7i0h-python3.7-slicedimage-4.1.1.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/0mima6mg547mhfdgj1g64alf3r0vnxn9-python3.7-streamz-0.5.2.drv': 1 dependencies couldn't be built
cannot build derivation '/nix/store/6c9avclfimmsyb9dfnb21zf5jj5v3834-python3.7-stumpy-1.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/krds7066356j8204kpbi8q43f95wdqwp-python3.7-uproot-3.11.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/2kb61zkv6s8j79fna7ksp8awbqqkp0sd-python3.7-dask-image-0.2.0.drv': 3 dependencies couldn't be built
cannot build derivation '/nix/store/fv1zkjvibr93jd98vpmyp5l642wybsgb-python3.7-intake-0.5.4.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/dnkf2j6mbdwh95q1dh4fzy49zafmlzck-python3.7-stytra-0.8.26.drv': 4 dependencies couldn't be built
cannot build derivation '/nix/store/d3n2r0ijj1pqsjz95mj2nsj7605sbzfb-python3.7-sunpy-1.0.6.drv': 4 dependencies couldn't be built
```
